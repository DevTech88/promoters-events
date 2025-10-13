import { StreamActions } from "@hotwired/turbo"

/* Custom Turbo Stream action to close the modal
* This action will be called from the server to close the modal.
* 
* It assumes that the modal is controlled by a Stimulus controller named "modal".
* The modal controller should have a method named "close" that handles the closing logic.
* If the modal controller is not found, it will simply hide the modal element.
* The modal element is expected to have the attribute data-controller="modal".
*
* Usage:
* In your Rails controller, you can use the following Turbo Stream response to close the modal:
* 
*   turbo_stream.after("modal", view_context.turbo_stream_action_tag("close_modal"))
*
* Fixes:
* - This fixes the issue where the modal remains open after a successful form submission.
* - Fixes issue after successful create or update and modal closes but when reopened it will fallback to html response instead of turbo frame response.
* - Ensures that the modal content is cleared and hidden properly.
* - Ensures a smooth user experience by properly closing the modal.
*/
StreamActions.close_modal = function() {
  const modal = document.querySelector('[data-controller="modal"]')
  if (modal && modal.controller) {
    modal.controller.close()
  } else if (modal) {
    modal.classList.add("hidden")
  }
}
